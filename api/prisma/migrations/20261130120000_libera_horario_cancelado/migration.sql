-- Pedidos cancelados deixam de ocupar o horário: reservaAtiva fica NULL e o
-- Postgres não compara NULLs em índices únicos.
ALTER TABLE "Orcamento" ADD COLUMN "reservaAtiva" BOOLEAN DEFAULT true;

UPDATE "Orcamento" SET "reservaAtiva" = NULL WHERE "status" = 'CANCELADO';

DROP INDEX "Orcamento_petshopId_dataAgendamento_horarioAgendamento_key";

CREATE UNIQUE INDEX "Orcamento_slot_reserva_ativa_key"
ON "Orcamento" ("petshopId", "dataAgendamento", "horarioAgendamento", "reservaAtiva");
