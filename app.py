import os
import mysql.connector
from fastapi import FastAPI, HTTPException
from fastapi.middleware.cors import CORSMiddleware
from pydantic import BaseModel, Field

# 1. Cria a aplicação apenas UMA vez com todas as descrições
app = FastAPI(
    title="API Arca Verde - Ecoponto Inteligente",
    description="Integração com Balança IoT e Visão Computacional para cálculo automático de XP",
    version="2.0.0"
)

# 2. Adiciona o CORS a essa aplicação para o telemóvel conseguir conectar
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)   
DB_CONFIG = {
    "host": os.getenv("DB_HOST", "localhost"),
    "user": os.getenv("DB_USER", "arca_api"),
    "password": os.getenv("DB_PASSWORD", "@Mnhm1808"),
    "database": "a3"

}


def obter_conexao():
    return mysql.connector.connect(**DB_CONFIG)


class ReciclagemEntrada(BaseModel):
    id_jogador: int = Field(gt=0)
    id_ecoponto: int = Field(gt=0)
    id_material: int = Field(gt=0)
    peso_kg: float = Field(gt=0)


@app.get("/materiais", tags=["Ecoponto IA"])
def listar_materiais():
    """Lista os materiais que o Ecoponto reconhece."""
    conexao = None
    cursor = None

    try:
        conexao = obter_conexao()
        cursor = conexao.cursor(dictionary=True)
        cursor.execute("SELECT * FROM CATEGORIA_MATERIAL")
        return cursor.fetchall()
    except mysql.connector.Error:
        raise HTTPException(
            status_code=500,
            detail="Não foi possível listar os materiais.",
        )
    finally:
        if cursor:
            cursor.close()
        if conexao and conexao.is_connected():
            conexao.close()


@app.post("/reciclar", tags=["Gamificação"])
def registar_reciclagem(dados: ReciclagemEntrada):
    """Registra uma reciclagem e retorna o XP calculado."""
    conexao = None
    cursor = None

    try:
        conexao = obter_conexao()
        cursor = conexao.cursor(dictionary=True)

        cursor.callproc(
            "sp_registrar_acao",
            [
                dados.id_jogador,
                dados.id_ecoponto,
                dados.id_material,
                dados.peso_kg,
            ],
        )

        cursor.execute(
            """
            SELECT r.peso_kg, r.xp_ganho, m.nome AS material
            FROM REGISTRO_RECICLAGEM r
            JOIN CATEGORIA_MATERIAL m ON r.id_material = m.id
            WHERE r.id_jogador = %s
            ORDER BY r.id DESC
            LIMIT 1
            """,
            (dados.id_jogador,),
        )
        ultimo_descarte = cursor.fetchone()

        cursor.execute(
            """
            SELECT id, nome, xp_total, nivel
            FROM JOGADOR
            WHERE id = %s
            """,
            (dados.id_jogador,),
        )
        jogador_atualizado = cursor.fetchone()

        conexao.commit()

        return {
            "status": "sucesso",
            "mensagem": "Leitura do Ecoponto Inteligente confirmada!",
            "detalhes_descarte": ultimo_descarte,
            "perfil": jogador_atualizado,
        }

    except mysql.connector.Error:
        if conexao and conexao.is_connected():
            conexao.rollback()
        raise HTTPException(
            status_code=500,
            detail="Não foi possível registrar a reciclagem.",
        )
    finally:
        if cursor:
            cursor.close()
        if conexao and conexao.is_connected():
            conexao.close()