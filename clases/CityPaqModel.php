<?php

class CityPaqModel extends ObjectModel
{

    public $id;
    public $id_product;
    public $id_store;
    public $created_at;

    public static $definition = [
        'table' => 'cex_cityPaqProducts',
        'primary' => 'id',
        'multilang' => false,
        'multishop' => false,
        'fields' => [
            'id_product'    => ['type' => self::TYPE_INT, 'validate' => 'isUnsignedId'],
            'id_store'      => ['type' => self::TYPE_INT, 'validate' => 'isUnsignedId'],
            'created_at'    => ['type' => self::TYPE_DATE, 'validate' => 'isDate'],
        ],
    ];

//    /**
//     * @param $id
//     * @param $id_lang
//     */
//    public function __construct($id = null, $id_lang = null) {
//        Shop::addTableAssociation(self::$definition['table'], array('type' => 'shop'));
//        parent::__construct($id, $id_lang);
//    }

    /**
     * {@inheritdoc}
     */
    public function add($autodate = true, $null_values = false)
    {

        if (!parent::add($autodate, $null_values)) {
            return false;
        }

        return true;
    }

    /**
     * {@inheritdoc}
     */
    public function update($null_values = false)
    {
        $return = parent::update($null_values);

        return $return;
    }

}