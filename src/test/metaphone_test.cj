internal package metaphone4cj.test

import std.unittest.*
import std.unittest.testmacro.*

import metaphone4cj.*

@Test
private class MetaphoneTest {
    @TestCase
    private func testMetaPhone() {
        @Assert(
            metaphone(''),
            ''
        )

        @Assert(
            metaphone('啊'),
            ''
        )

        @Assert(
            metaphone(' f o '),
            'F'
        )

        @Assert(
            metaphone('0f1o2'),
            'F'
        )

        @Assert(
            metaphone('0 1 2'),
            ''
        )

        @Assert(
            metaphone('Agrippa'),
            'AKRP'
        )

        @Assert(
            metaphone('wy'),
            ''
        )

        @Assert(
            metaphone('oo'),
            'O'
        )

        @Assert(
            metaphone('ee'),
            'E'
        )

        @Assert(
            metaphone('ii'),
            'I'
        )

        @Assert(
            metaphone('uu'),
            'U'
        )

        @Assert(
            metaphone('sci'),
            'S'
        )

        @Assert(
            metaphone('acceptingness'),
            'AKSPTNKNS'
        )

        @Assert(
            metaphone('kool-aid'),
            'KLT'
        )

        @Assert(
            metaphone('abandonware'),
            'ABNTNWR'
        )

        @Assert(
            metaphone('hiccups'),
            'HKKPS'
        )

        @Assert(
            metaphone('knack'),
            'NK'
        )

        @Assert(
            metaphone('gnarl'),
            'NRL'
        )

        @Assert(
            metaphone('pneumatics'),
            'NMTKS'
        )

        @Assert(
            metaphone('aerial'),
            'ERL'
        )

        @Assert(
            metaphone('wrestler'),
            'RSTLR'
        )

        @Assert(
            metaphone('climb'),
            'KLM'
        )

        @Assert(
            metaphone('arithmetician'),
            'AR0MTXN'
        )

        @Assert(
            metaphone('abroach'),
            'ABRX'
        )

        @Assert(
            metaphone('discharge'),
            'TSXRJ'
        )

        @Assert(
            metaphone('vicious'),
            'FSS'
        )

        @Assert(
            metaphone('vice'),
            'FS'
        )

        @Assert(
            metaphone('conspiracy'),
            'KNSPRS'
        )

        @Assert(
            metaphone('abject'),
            'ABJKT'
        )

        @Assert(
            metaphone('abridge'),
            'ABRJ'
        )

        @Assert(
            metaphone('sedgy'),
            'SJ'
        )

        @Assert(
            metaphone('grudging'),
            'KRJNK'
        )

        @Assert(
            metaphone('abandon'),
            'ABNTN'
        )

        @Assert(
            metaphone('affright'),
            'AFRFT'
        )

        @Assert(
            metaphone('arraign'),
            'ARN'
        )

        @Assert(
            metaphone('assigned'),
            'ASNT'
        )

        @Assert(
            metaphone('agile'),
            'AJL'
        )

        @Assert(
            metaphone('allege'),
            'ALJ'
        )

        @Assert(
            metaphone('apology'),
            'APLJ'
        )

        @Assert(
            metaphone('young'),
            'YNK'
        )

        @Assert(
            metaphone('pharaoh'),
            'FR'
        )

        @Assert(
            metaphone('antick'),
            'ANTK'
        )

        @Assert(
            metaphone('alphabet'),
            'ALFBT'
        )

        @Assert(
            metaphone('aqua'),
            'AK'
        )

        @Assert(
            metaphone('abash'),
            'ABX'
        )

        @Assert(
            metaphone('Asia'),
            'AX'
        )

        @Assert(
            metaphone('decision'),
            'TSXN'
        )

        @Assert(
            metaphone('dalmatian'),
            'TLMXN'
        )

        @Assert(
            metaphone('alteration'),
            'ALTRXN'
        )

        @Assert(
            metaphone('although'),
            'AL0'
        )

        @Assert(
            metaphone('dispatch'),
            'TSPX'
        )

        @Assert(
            metaphone('above'),
            'ABF'
        )

        @Assert(
            metaphone('whale'),
            'WL'
        )

        @Assert(
            metaphone('allow'),
            'AL'
        )

        @Assert(
            metaphone('Xanthippe'),
            'SN0P'
        )

        @Assert(
            metaphone('axe'),
            'AKS'
        )

        @Assert(
            metaphone('betrays'),
            'BTRS'
        )

        @Assert(
            metaphone('amazed'),
            'AMST'
        )

        @Assert(
            metaphone('appearance'),
            'APRNS'
        )

        @Assert(
            metaphone('HICCUPS'),
            metaphone('hiccups')
        )

        @Assert(
            metaphone('HiCcUpS'),
            metaphone('hiccups')
        )

    }
}