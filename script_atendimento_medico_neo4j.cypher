// ================================================================
// SCRIPT COMPLETO - MODELO DE ATENDIMENTO MÉDICO EM NEO4J
// Inclui: criação do modelo (nós + relacionamentos) e consultas
// ================================================================

// ------------------------------------------------
// 1) LIMPAR O BANCO (CUIDADO: APAGA TUDO)
// ------------------------------------------------
MATCH (n) DETACH DELETE n;

// ------------------------------------------------
// 2) CRIAR ESPECIALIDADES
// ------------------------------------------------
CREATE
  (espP:Especialidade {nome: "Pediatra"}),
  (espO:Especialidade {nome: "Oftalmologista"}),
  (espC:Especialidade {nome: "Cardiologista"});

// ------------------------------------------------
// 3) CRIAR MÉDICOS
// ------------------------------------------------
CREATE
  (m1:Medico {nome: "Dra. Ana Silva"}),
  (m2:Medico {nome: "Dr. Bruno Costa"}),
  (m3:Medico {nome: "Dr. Carlos Lima"}),
  (m4:Medico {nome: "Dra. Daniela Rocha"}),
  (m5:Medico {nome: "Dr. Eduardo Souza"}),
  (m6:Medico {nome: "Dra. Fernanda Alves"});

// ------------------------------------------------
// 4) RELACIONAR MÉDICOS ÀS ESPECIALIDADES
//    2 médicos para cada especialidade
// ------------------------------------------------
CREATE
  (m1)-[:TEM_ESPECIALIDADE]->(espP),
  (m2)-[:TEM_ESPECIALIDADE]->(espP),
  (m3)-[:TEM_ESPECIALIDADE]->(espO),
  (m4)-[:TEM_ESPECIALIDADE]->(espO),
  (m5)-[:TEM_ESPECIALIDADE]->(espC),
  (m6)-[:TEM_ESPECIALIDADE]->(espC);

// ------------------------------------------------
// 5) CRIAR HOSPITAIS
// ------------------------------------------------
CREATE
  (h1:Hospital {nome: "Hospital Central"}),
  (h2:Hospital {nome: "Hospital São Lucas"}),
  (h3:Hospital {nome: "Hospital Vida Nova"}),
  (h4:Hospital {nome: "Hospital Santa Maria"}),
  (h5:Hospital {nome: "Clínica Boa Saúde"});

// ------------------------------------------------
// 6) RELACIONAR MÉDICOS AOS HOSPITAIS (ATENDE_EM)
// ------------------------------------------------
CREATE
  (m1)-[:ATENDE_EM]->(h1),
  (m1)-[:ATENDE_EM]->(h3),
  (m2)-[:ATENDE_EM]->(h2),
  (m3)-[:ATENDE_EM]->(h1),
  (m3)-[:ATENDE_EM]->(h4),
  (m4)-[:ATENDE_EM]->(h5),
  (m5)-[:ATENDE_EM]->(h2),
  (m5)-[:ATENDE_EM]->(h3),
  (m6)-[:ATENDE_EM]->(h4),
  (m6)-[:ATENDE_EM]->(h5);

// ------------------------------------------------
// 7) CRIAR PLANOS DE SAÚDE
// ------------------------------------------------
CREATE
  (pl1:PlanoSaude {nome: "SaúdePlus"}),
  (pl2:PlanoSaude {nome: "VidaTotal"}),
  (pl3:PlanoSaude {nome: "BemEstar"});

// ------------------------------------------------
// 8) RELACIONAR MÉDICOS AOS PLANOS (ACEITA_PLANO)
// ------------------------------------------------
CREATE
  (m1)-[:ACEITA_PLANO]->(pl1),
  (m1)-[:ACEITA_PLANO]->(pl2),

  (m2)-[:ACEITA_PLANO]->(pl1),

  (m3)-[:ACEITA_PLANO]->(pl2),
  (m3)-[:ACEITA_PLANO]->(pl3),

  (m4)-[:ACEITA_PLANO]->(pl3),

  (m5)-[:ACEITA_PLANO]->(pl1),
  (m5)-[:ACEITA_PLANO]->(pl3),

  (m6)-[:ACEITA_PLANO]->(pl2);

// ------------------------------------------------
// 9) CRIAR PACIENTES
// ------------------------------------------------
CREATE
  (p1:Paciente {nome: "João Souza"}),
  (p2:Paciente {nome: "Mariana Lima"}),
  (p3:Paciente {nome: "Pedro Santos"}),
  (p4:Paciente {nome: "Carla Ferreira"}),
  (p5:Paciente {nome: "Lucas Andrade"});

// ------------------------------------------------
// 10) RELACIONAR PACIENTES AOS PLANOS (TEM_PLANO)
// ------------------------------------------------
CREATE
  (p1)-[:TEM_PLANO]->(pl1),
  (p2)-[:TEM_PLANO]->(pl2),
  (p3)-[:TEM_PLANO]->(pl3),
  (p4)-[:TEM_PLANO]->(pl1),
  (p5)-[:TEM_PLANO]->(pl2);

// ------------------------------------------------
// 11) CRIAR CONSULTAS (10 CONSULTAS) COMO NÓS
//     Consulta ligada ao Paciente e ao Médico
// ------------------------------------------------
CREATE
  (c1:Consulta  {id: 1, data: date("2025-01-10"), motivo: "Consulta de rotina pediatria"}),
  (c2:Consulta  {id: 2, data: date("2025-01-15"), motivo: "Retorno pediatria"}),
  (c3:Consulta  {id: 3, data: date("2025-02-01"), motivo: "Avaliação oftalmológica"}),
  (c4:Consulta  {id: 4, data: date("2025-02-10"), motivo: "Retorno oftalmologia"}),
  (c5:Consulta  {id: 5, data: date("2025-02-15"), motivo: "Avaliação cardiológica"}),
  (c6:Consulta  {id: 6, data: date("2025-03-01"), motivo: "Check-up cardiologia"}),
  (c7:Consulta  {id: 7, data: date("2025-03-05"), motivo: "Consulta pediatra - febre"}),
  (c8:Consulta  {id: 8, data: date("2025-03-20"), motivo: "Dor no peito"}),
  (c9:Consulta  {id: 9, data: date("2025-04-01"), motivo: "Avaliação pediatra"}),
  (c10:Consulta {id: 10, data: date("2025-04-15"), motivo: "Revisão oftalmológica"});

// ------------------------------------------------
// 12) RELACIONAR CONSULTAS COM PACIENTES E MÉDICOS
//     Paciente -[:REALIZOU_CONSULTA]-> Consulta -[:COM_MEDICO]-> Médico
// ------------------------------------------------
MATCH
  (p1:Paciente {nome: "João Souza"}),
  (p2:Paciente {nome: "Mariana Lima"}),
  (p3:Paciente {nome: "Pedro Santos"}),
  (p4:Paciente {nome: "Carla Ferreira"}),
  (p5:Paciente {nome: "Lucas Andrade"}),
  (m1:Medico {nome: "Dra. Ana Silva"}),
  (m2:Medico {nome: "Dr. Bruno Costa"}),
  (m3:Medico {nome: "Dr. Carlos Lima"}),
  (m4:Medico {nome: "Dra. Daniela Rocha"}),
  (m5:Medico {nome: "Dr. Eduardo Souza"}),
  (m6:Medico {nome: "Dra. Fernanda Alves"}),
  (c1:Consulta {id: 1}),
  (c2:Consulta {id: 2}),
  (c3:Consulta {id: 3}),
  (c4:Consulta {id: 4}),
  (c5:Consulta {id: 5}),
  (c6:Consulta {id: 6}),
  (c7:Consulta {id: 7}),
  (c8:Consulta {id: 8}),
  (c9:Consulta {id: 9}),
  (c10:Consulta {id: 10})
CREATE
  (p1)-[:REALIZOU_CONSULTA]->(c1),
  (c1)-[:COM_MEDICO]->(m1),

  (p1)-[:REALIZOU_CONSULTA]->(c2),
  (c2)-[:COM_MEDICO]->(m2),

  (p2)-[:REALIZOU_CONSULTA]->(c3),
  (c3)-[:COM_MEDICO]->(m3),

  (p2)-[:REALIZOU_CONSULTA]->(c4),
  (c4)-[:COM_MEDICO]->(m4),

  (p3)-[:REALIZOU_CONSULTA]->(c5),
  (c5)-[:COM_MEDICO]->(m5),

  (p3)-[:REALIZOU_CONSULTA]->(c6),
  (c6)-[:COM_MEDICO]->(m6),

  (p4)-[:REALIZOU_CONSULTA]->(c7),
  (c7)-[:COM_MEDICO]->(m1),

  (p4)-[:REALIZOU_CONSULTA]->(c8),
  (c8)-[:COM_MEDICO]->(m5),

  (p5)-[:REALIZOU_CONSULTA]->(c9),
  (c9)-[:COM_MEDICO]->(m2),

  (p5)-[:REALIZOU_CONSULTA]->(c10),
  (c10)-[:COM_MEDICO]->(m3);

// ------------------------------------------------
// 13) CONSULTAS REQUERIDAS NO EXERCÍCIO
// ------------------------------------------------

// 13.1) Listar médicos de uma especialidade específica
// Exemplo: Pediatra
MATCH (m:Medico)-[:TEM_ESPECIALIDADE]->(e:Especialidade)
WHERE e.nome = "Pediatra"
RETURN m.nome AS medico, e.nome AS especialidade;

// 13.2) Encontrar médicos que aceitem um determinado plano de saúde
// Exemplo: SaúdePlus
MATCH (m:Medico)-[:ACEITA_PLANO]->(p:PlanoSaude)
WHERE p.nome = "SaúdePlus"
RETURN m.nome AS medico, p.nome AS plano;

// 13.3) Listar hospitais e os médicos que atendem neles
MATCH (h:Hospital)<-[:ATENDE_EM]-(m:Medico)
RETURN
  h.nome AS hospital,
  collect(m.nome) AS medicos
ORDER BY hospital;

// 13.4) Obter todas as consultas de um paciente
// Exemplo: João Souza
MATCH (p:Paciente {nome: "João Souza"})-[:REALIZOU_CONSULTA]->(c:Consulta)-[:COM_MEDICO]->(m:Medico)
RETURN
  c.id      AS idConsulta,
  c.data    AS data,
  c.motivo  AS motivo,
  m.nome    AS medico
ORDER BY c.data;

// 13.5) Listar especialidades disponíveis em determinado hospital
// Exemplo: Hospital Central
MATCH (h:Hospital {nome: "Hospital Central"})<-[:ATENDE_EM]-(m:Medico)-[:TEM_ESPECIALIDADE]->(e:Especialidade)
RETURN DISTINCT e.nome AS especialidade
ORDER BY especialidade;

// 13.6) Listar todos os médicos que podem atender ao plano de saúde de um paciente
// Exemplo: paciente João Souza
MATCH (p:Paciente {nome: "João Souza"})-[:TEM_PLANO]->(pl:PlanoSaude)
MATCH (m:Medico)-[:ACEITA_PLANO]->(pl)
RETURN DISTINCT
  p.nome AS paciente,
  pl.nome AS plano,
  m.nome AS medico
ORDER BY medico;

// 13.7) Exibir o total de consultas realizadas por médico
MATCH (m:Medico)<-[:COM_MEDICO]-(c:Consulta)
RETURN
  m.nome AS medico,
  count(c) AS totalConsultas
ORDER BY totalConsultas DESC, medico;
