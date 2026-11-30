module

public import Book
public import CompactData.Offers119
public import CompactData.Offers120
public import CompactData.Offers121
public import CompactData.Offers122
public import CompactData.Offers123
public import CompactData.Offers124
public import CompactData.Offers125

@[expose] public section

namespace Frankl.Compact.Data
open Frankl.Packed (Table)
open Frankl.GridRounding
set_option maxHeartbeats 0
set_option maxRecDepth 16000
set_option exponentiation.threshold 30000
noncomputable section

def orders21 : ℕ → Bids
  | 21 => [(91220149,offer1919)]
  | 22 => [(91215497,offer1920),(4651,offer1921)]
  | 23 => [(91214916,offer1922),(5233,offer1923)]
  | 24 => [(91213692,offer1924),(6457,offer1925)]
  | 25 => [(91212589,offer1926),(7560,offer1927)]
  | 26 => [(91206016,offer1928),(8527,offer1929),(5606,offer1930)]
  | 27 => [(91200685,offer1931),(9903,offer1932),(9561,offer1933)]
  | 28 => [(82777435,offer1934),(9546,offer1935),(8433167,offer1936)]
  | 29 => [(37284149,offer1937),(24656688,offer1938),(29279311,offer1939)]
  | 30 => [(13202711,offer1940),(49401129,offer1941),(28616309,offer1942)]
  | 31 => [(1359488,offer1943),(51851213,offer1944),(38009447,offer1945)]
  | 32 => [(31571212,offer1946),(59648936,offer1947)]
  | 33 => [(29627064,offer1948),(61593085,offer1949)]
  | 34 => [(91220149,offer1950)]
  | 35 => [(91220149,offer1951)]
  | 36 => [(91216627,offer1952),(3522,offer1953)]
  | 37 => [(36535916,offer1954),(54684233,offer1955)]
  | 38 => [(91220149,offer1956)]
  | 39 => [(91220149,offer1957)]
  | 40 => [(91220149,offer1958)]
  | 41 => [(91220149,offer1959)]
  | 42 => [(91220149,offer1960)]
  | 43 => [(91220149,offer1961)]
  | 44 => [(8398,offer1962),(91211750,offer1963)]
  | 45 => [(87382351,offer1964),(3837797,offer1965)]
  | 46 => [(91211252,offer1966),(8897,offer1967)]
  | 47 => [(91208999,offer1968),(11149,offer1969)]
  | 48 => [(91220149,offer1970)]
  | 49 => [(91220149,offer1971)]
  | 50 => [(91220149,offer1972)]
  | 51 => [(91220149,offer1973)]
  | 52 => [(91220149,offer1974)]
  | 53 => [(91220149,offer1975)]
  | 54 => [(91220149,offer1976)]
  | 55 => [(91220149,offer1977)]
  | 56 => [(91220149,offer1978)]
  | 57 => [(91220149,offer1979)]
  | 58 => [(91220149,offer1980)]
  | 59 => [(91220149,offer1981)]
  | 60 => [(91220149,offer1982)]
  | 61 => [(91220149,offer1983)]
  | 62 => [(91220149,offer1984)]
  | 63 => [(91220149,offer1985)]
  | 64 => [(91220149,offer1986)]
  | 65 => [(91220149,offer1987)]
  | 66 => [(91220149,offer1988)]
  | 67 => [(91220149,offer1989)]
  | 68 => [(91220149,offer1990)]
  | 69 => [(91220149,offer1991)]
  | 70 => [(91220149,offer1992)]
  | 71 => [(91220149,offer1993)]
  | 72 => [(91220146,offer1994),(3,offer1995)]
  | 73 => [(16733,offer1996),(91203415,offer1997)]
  | 74 => [(8904,offer1998),(91211245,offer1999)]
  | 75 => [(10162,offer2000),(91209987,offer2001)]
  | 76 => [(91220149,offer2002)]
  | 77 => [(91220149,offer2003)]
  | 78 => [(91220149,offer2004)]
  | 79 => [(91220149,offer2004)]
  | 80 => [(91220149,offer2004)]
  | 81 => [(91220149,offer2004)]
  | 82 => [(91220149,offer2004)]
  | 83 => [(91220149,offer2004)]
  | 84 => [(91220149,offer2004)]
  | 85 => [(91220149,offer2004)]
  | 86 => [(91220149,offer2004)]
  | 87 => [(91220149,offer2004)]
  | 88 => [(91220149,offer2004)]
  | 89 => [(91220149,offer2004)]
  | 90 => [(91220149,offer2004)]
  | 91 => [(91220149,offer2004)]
  | 92 => [(91220149,offer2004)]
  | 93 => [(91220149,offer2004)]
  | 94 => [(91220149,offer2004)]
  | 95 => [(91220149,offer2004)]
  | _ => []
def cut21 : Cut := ⟨21,91220149,fun b => orders21 b.val⟩

end
end Frankl.Compact.Data
