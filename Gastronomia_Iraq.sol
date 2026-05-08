// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * @title Gastronomia_Iraq
 * @dev Registro de hidratación de granos y termodinámica de fuego radiante.
 * Serie: Sabores de Asia (#10) - Nodo Mesopotamia
 */
contract Gastronomia_Iraq {

    error RangoExcedido(string parametro, uint256 valor);
    error YaVotado(address voter);
    error IDInvalido(uint256 id);
    error NombreRequerido();

    struct Plato {
        string nombre;
        string ingredientes;
        string preparacion;
        uint256 anguloFuegoRadiante;    // Inclinación técnica (1-90 grados)
        uint256 ratioHidratacionGrano;  // Porcentaje de absorción (1-100)
        bool usaFuegoIndirecto;         // Validador de calor radiante
        uint256 likes;
        uint256 dislikes;
    }

    mapping(uint256 => Plato) public registroCulinario;
    mapping(uint256 => mapping(address => bool)) public hasVoted;
    
    uint256 public totalRegistros;
    address public owner;

    constructor() {
        owner = msg.sender;
        // Registro inicial: Masgouf (Ingeniería de fuego circular)
        registrarPlato(
            "Masgouf", 
            "Carpa de rio, sal, limon, especias.", 
            "Coccion vertical con fuego circular radiante para deshidratacion lenta de la piel.", 
            45, 
            10, 
            true
        );
    }

    function registrarPlato(
        string memory _n, 
        string memory _i, 
        string memory _p, 
        uint256 _ang, 
        uint256 _rat, 
        bool _fuego
    ) public {
        if (bytes(_n).length == 0) revert NombreRequerido();
        if (_ang > 90) revert RangoExcedido("Angulo", _ang);
        if (_rat > 100) revert RangoExcedido("Hidratacion", _rat);

        totalRegistros++;
        registroCulinario[totalRegistros] = Plato({
            nombre: _n,
            ingredientes: _i,
            preparacion: _p,
            anguloFuegoRadiante: _ang,
            ratioHidratacionGrano: _rat,
            usaFuegoIndirecto: _fuego,
            likes: 0,
            dislikes: 0
        });
    }

    // --- Funciones de Votación (Gobernanza) ---

    function darLike(uint256 _id) public {
        if (_id == 0 || _id > totalRegistros) revert IDInvalido(_id);
        if (hasVoted[_id][msg.sender]) revert YaVotado(msg.sender);
        
        registroCulinario[_id].likes++;
        hasVoted[_id][msg.sender] = true;
    }

    function darDislike(uint256 _id) public {
        if (_id == 0 || _id > totalRegistros) revert IDInvalido(_id);
        if (hasVoted[_id][msg.sender]) revert YaVotado(msg.sender);
        
        registroCulinario[_id].dislikes++;
        hasVoted[_id][msg.sender] = true;
    }
}
