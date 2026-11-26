/************************************************************************
 *
 * filter.h
 *
 * (c) Copyright 2001-2004 Analog Devices, Inc.  All rights reserved.
 *     $Revision: 1.11 $
 ************************************************************************/

#pragma once
#ifndef __NO_BUILTIN
#pragma system_header /* filter.h */
#endif

#ifndef __FILTER_DEFINED
#define __FILTER_DEFINED

#if defined(__cplusplus)
extern "C" {
#endif


/*______________________________________________________________________

  This header file contains FFT, CONVOLUTION, FILTER, and COMPANDING 
  functions, that have been optimised for 2116x, 2126x and 2136x.

  part 1: FFT functions
  ______________________________________________________________________
*/

#if defined(__2116x__) || defined(__2126x__) || defined(__2136x__)

/*
   ensure that complex_float is defined
*/
#include <complex.h>

/*____________ N-point complex input fast Fourier transform ____________*/

#if !defined(__NOSIMD__)
                          _Pragma("linkage_name _cfft65536_simd")
  complex_float *cfft65536(complex_float _input[], complex_float _output[]);

                          _Pragma("linkage_name _cfft32768_simd")
  complex_float *cfft32768(complex_float _input[], complex_float _output[]);

                          _Pragma("linkage_name _cfft16384_simd")
  complex_float *cfft16384(complex_float _input[], complex_float _output[]);

                          _Pragma("linkage_name _cfft8192_simd")
  complex_float *cfft8192(complex_float _input[], complex_float _output[]);

                          _Pragma("linkage_name _cfft4096_simd")
  complex_float *cfft4096(complex_float _input[], complex_float _output[]);

                          _Pragma("linkage_name _cfft2048_simd")
  complex_float *cfft2048(complex_float _input[], complex_float _output[]);

                          _Pragma("linkage_name _cfft1024_simd")
  complex_float *cfft1024(complex_float _input[], complex_float _output[]);

                          _Pragma("linkage_name _cfft512_simd")
  complex_float *cfft512(complex_float _input[], complex_float _output[]);

                          _Pragma("linkage_name _cfft256_simd")
  complex_float *cfft256(complex_float _input[], complex_float _output[]);

                          _Pragma("linkage_name _cfft128_simd")
  complex_float *cfft128(complex_float _input[], complex_float _output[]);

                          _Pragma("linkage_name _cfft64_simd")
  complex_float *cfft64(complex_float _input[], complex_float _output[]);

                          _Pragma("linkage_name _cfft32_simd")
  complex_float *cfft32(complex_float _input[], complex_float _output[]);

                          _Pragma("linkage_name _cfft16_simd")
  complex_float *cfft16(complex_float _input[], complex_float _output[]);

                          _Pragma("linkage_name _cfft8_simd")
  complex_float *cfft8(complex_float _input[], complex_float _output[]);

#else

  /* non-SIMD variants */
                          _Pragma("linkage_name _cfft65536_nonSIMD")
  complex_float *cfft65536(complex_float _input[], complex_float _output[]);

                          _Pragma("linkage_name _cfft32768_nonSIMD")
  complex_float *cfft32768(complex_float _input[], complex_float _output[]);

                          _Pragma("linkage_name _cfft16384_nonSIMD")
  complex_float *cfft16384(complex_float _input[], complex_float _output[]);

                          _Pragma("linkage_name _cfft8192_nonSIMD")
  complex_float *cfft8192(complex_float _input[], complex_float _output[]);

                          _Pragma("linkage_name _cfft4096_nonSIMD")
  complex_float *cfft4096(complex_float _input[], complex_float _output[]);

                          _Pragma("linkage_name _cfft2048_nonSIMD")
  complex_float *cfft2048(complex_float _input[], complex_float _output[]);

                          _Pragma("linkage_name _cfft1024_nonSIMD")
  complex_float *cfft1024(complex_float _input[], complex_float _output[]);

                          _Pragma("linkage_name _cfft512_nonSIMD")
  complex_float *cfft512(complex_float _input[], complex_float _output[]);

                          _Pragma("linkage_name _cfft256_nonSIMD")
  complex_float *cfft256(complex_float _input[], complex_float _output[]);

                          _Pragma("linkage_name _cfft128_nonSIMD")
  complex_float *cfft128(complex_float _input[], complex_float _output[]);

                          _Pragma("linkage_name _cfft64_nonSIMD")
  complex_float *cfft64(complex_float _input[], complex_float _output[]);

                          _Pragma("linkage_name _cfft32_nonSIMD")
  complex_float *cfft32(complex_float _input[], complex_float _output[]);

                          _Pragma("linkage_name _cfft16_nonSIMD")
  complex_float *cfft16(complex_float _input[], complex_float _output[]);

                          _Pragma("linkage_name _cfft8_nonSIMD")
  complex_float *cfft8(complex_float _input[], complex_float _output[]);

#endif


/*_________ Fast N-point complex input fast Fourier transform __________*/

                          _Pragma("linkage_name _cfftf_simd")
  void cfftf(float _data_real[], float _data_imag[],
             float _temp_real[], float _temp_imag[],
             const float _twid_real[], const float _twid_imag[], int _n);

  void twidfftf(float _twid_real[], float _twid_imag[], int _n);



/*______________ N-point real input fast Fourier transform _____________*/

#if !defined(__NOSIMD__)
                          _Pragma("linkage_name _rfft65536_simd")
  complex_float *rfft65536(float _input[], complex_float _output[]);

                          _Pragma("linkage_name _rfft32768_simd")
  complex_float *rfft32768(float _input[], complex_float _output[]);

                          _Pragma("linkage_name _rfft16384_simd")
  complex_float *rfft16384(float _input[], complex_float _output[]);

                          _Pragma("linkage_name _rfft8192_simd")
  complex_float *rfft8192(float _input[], complex_float _output[]);

                          _Pragma("linkage_name _rfft4096_simd")
  complex_float *rfft4096(float _input[], complex_float _output[]);

                          _Pragma("linkage_name _rfft2048_simd")
  complex_float *rfft2048(float _input[], complex_float _output[]);

                          _Pragma("linkage_name _rfft1024_simd")
  complex_float *rfft1024(float _input[], complex_float _output[]);

                          _Pragma("linkage_name _rfft512_simd")
  complex_float *rfft512(float _input[], complex_float _output[]);

                          _Pragma("linkage_name _rfft256_simd")
  complex_float *rfft256(float _input[], complex_float _output[]);

                          _Pragma("linkage_name _rfft128_simd")
  complex_float *rfft128(float _input[], complex_float _output[]);

                          _Pragma("linkage_name _rfft64_simd")
  complex_float *rfft64(float _input[], complex_float _output[]);

                          _Pragma("linkage_name _rfft32_simd")
  complex_float *rfft32(float _input[], complex_float _output[]);

                          _Pragma("linkage_name _rfft16_simd")
  complex_float *rfft16(float _input[], complex_float _output[]);

#else

  /* non-SIMD variants */
                          _Pragma("linkage_name _rfft65536_nonSIMD")
  complex_float *rfft65536(float _input[], complex_float _output[]);

                          _Pragma("linkage_name _rfft32768_nonSIMD")
  complex_float *rfft32768(float _input[], complex_float _output[]);

                          _Pragma("linkage_name _rfft16384_nonSIMD")
  complex_float *rfft16384(float _input[], complex_float _output[]);

                          _Pragma("linkage_name _rfft8192_nonSIMD")
  complex_float *rfft8192(float _input[], complex_float _output[]);

                          _Pragma("linkage_name _rfft4096_nonSIMD")
  complex_float *rfft4096(float _input[], complex_float _output[]);

                          _Pragma("linkage_name _rfft2048_nonSIMD")
  complex_float *rfft2048(float _input[], complex_float _output[]);

                          _Pragma("linkage_name _rfft1024_nonSIMD")
  complex_float *rfft1024(float _input[], complex_float _output[]);

                          _Pragma("linkage_name _rfft512_nonSIMD")
  complex_float *rfft512(float _input[], complex_float _output[]);

                          _Pragma("linkage_name _rfft256_nonSIMD")
  complex_float *rfft256(float _input[], complex_float _output[]);

                          _Pragma("linkage_name _rfft128_nonSIMD")
  complex_float *rfft128(float _input[], complex_float _output[]);

                          _Pragma("linkage_name _rfft64_nonSIMD")
  complex_float *rfft64(float _input[], complex_float _output[]);

                          _Pragma("linkage_name _rfft32_nonSIMD")
  complex_float *rfft32(float _input[], complex_float _output[]);

                          _Pragma("linkage_name _rfft16_nonSIMD")
  complex_float *rfft16(float _input[], complex_float _output[]);

#endif


/*_________N-point inverse complex input fast Fourier transform ________*/

#if !defined(__NOSIMD__)
                          _Pragma("linkage_name _ifft65536_simd")
  complex_float *ifft65536(complex_float _input[], complex_float _output[]);

                          _Pragma("linkage_name _ifft32768_simd")
  complex_float *ifft32768(complex_float _input[], complex_float _output[]);

                          _Pragma("linkage_name _ifft16384_simd")
  complex_float *ifft16384(complex_float _input[], complex_float _output[]);

                          _Pragma("linkage_name _ifft8192_simd")
  complex_float *ifft8192(complex_float _input[], complex_float _output[]);

                          _Pragma("linkage_name _ifft4096_simd")
  complex_float *ifft4096(complex_float _input[], complex_float _output[]);

                          _Pragma("linkage_name _ifft2048_simd")
  complex_float *ifft2048(complex_float _input[], complex_float _output[]);

                          _Pragma("linkage_name _ifft1024_simd")
  complex_float *ifft1024(complex_float _input[], complex_float _output[]);

                          _Pragma("linkage_name _ifft512_simd")
  complex_float *ifft512(complex_float _input[], complex_float _output[]);

                          _Pragma("linkage_name _ifft256_simd")
  complex_float *ifft256(complex_float _input[], complex_float _output[]);

                          _Pragma("linkage_name _ifft128_simd")
  complex_float *ifft128(complex_float _input[], complex_float _output[]);

                          _Pragma("linkage_name _ifft64_simd")
  complex_float *ifft64(complex_float _input[], complex_float _output[]);

                          _Pragma("linkage_name _ifft32_simd")
  complex_float *ifft32(complex_float _input[], complex_float _output[]);

                          _Pragma("linkage_name _ifft16_simd")
  complex_float *ifft16(complex_float _input[], complex_float _output[]);

                          _Pragma("linkage_name _ifft8_simd")
  complex_float *ifft8(complex_float _input[], complex_float _output[]);

#else

  /* non-SIMD variants */
                          _Pragma("linkage_name _ifft65536_nonSIMD")
  complex_float *ifft65536(complex_float _input[], complex_float _output[]);

                          _Pragma("linkage_name _ifft32768_nonSIMD")
  complex_float *ifft32768(complex_float _input[], complex_float _output[]);

                          _Pragma("linkage_name _ifft16384_nonSIMD")
  complex_float *ifft16384(complex_float _input[], complex_float _output[]);

                          _Pragma("linkage_name _ifft8192_nonSIMD")
  complex_float *ifft8192(complex_float _input[], complex_float _output[]);

                          _Pragma("linkage_name _ifft4096_nonSIMD")
  complex_float *ifft4096(complex_float _input[], complex_float _output[]);

                          _Pragma("linkage_name _ifft2048_nonSIMD")
  complex_float *ifft2048(complex_float _input[], complex_float _output[]);

                          _Pragma("linkage_name _ifft1024_nonSIMD")
  complex_float *ifft1024(complex_float _input[], complex_float _output[]);

                          _Pragma("linkage_name _ifft512_nonSIMD")
  complex_float *ifft512(complex_float _input[], complex_float _output[]);

                          _Pragma("linkage_name _ifft256_nonSIMD")
  complex_float *ifft256(complex_float _input[], complex_float _output[]);

                          _Pragma("linkage_name _ifft128_nonSIMD")
  complex_float *ifft128(complex_float _input[], complex_float _output[]);

                          _Pragma("linkage_name _ifft64_nonSIMD")
  complex_float *ifft64(complex_float _input[], complex_float _output[]);

                          _Pragma("linkage_name _ifft32_nonSIMD")
  complex_float *ifft32(complex_float _input[], complex_float _output[]);

                          _Pragma("linkage_name _ifft16_nonSIMD")
  complex_float *ifft16(complex_float _input[], complex_float _output[]);

                          _Pragma("linkage_name _ifft8_nonSIMD")
  complex_float *ifft8(complex_float _input[], complex_float _output[]);

#endif


/*______________ Compute Fast Fourier Transform Magnitude  ____________*/

#if defined(__NOSIMD__)
                        _Pragma("linkage_name _cfft_mag_nonSIMD")
  float *cfft_mag(complex_float _input[], float _output[], int _fftsize);

                        _Pragma("linkage_name _rfft_mag_nonSIMD")
  float *rfft_mag(complex_float _input[], float _output[], int _fftsize);

                        _Pragma("linkage_name _rfft_mag")
  float *fft_mag(complex_float _input[], float _output[], int _fftsize);

#else
                        _Pragma("linkage_name _cfft_mag_simd")
  float *cfft_mag(complex_float _input[], float _output[], int _fftsize);

                        _Pragma("linkage_name _rfft_mag_simd")
  float *rfft_mag(complex_float _input[], float _output[], int _fftsize);

                        _Pragma("linkage_name _rfft_mag_simd")
  float *fft_mag(complex_float _input[], float _output[], int _fftsize);
#endif


/*______________________________________________________________________

  This header file contains 
  FFT, CONVOLUTION, FILTER, and COMPANDING functions

  part 2: CONVOLUTION
  ______________________________________________________________________
*/

  float *convolve(const float _input_x1[], int _size_x1,
                  const float _input_x2[], int _size_x2, float _output[]);


/*______________________________________________________________________

  This header file contains
  FFT, CONVOLUTION, FILTER, and COMPANDING functions

  part 3: FILTERS
  ______________________________________________________________________
*/

#if !defined(__NOSIMD__)
                        _Pragma("linkage_name _fir_vec")
  float *fir(const float _input[], float _output[],
             const float __pm _coeffs[], float _state[],
             int _samples, int _taps);

#else

  /* non-SIMD variant */
                        _Pragma("linkage_name _fir_vec_nonSIMD")
  float *fir(const float _input[], float _output[],
             const float __pm _coeffs[], float _state[],
             int _samples, int _taps);
#endif

                        _Pragma("linkage_name _iir_vec")
  float *iir(const float _input[], float _output[],
             const float __pm _coeffs[], float _state[],
             int _samples, int _sections);

                        _Pragma("linkage_name _biquad_vec")
  float *biquad(const float _input[], float _output[],
             const float __pm _coeffs[], float _state[],
             int _samples, int _sections);

/*______________________________________________________________________

  This header file contains
  FFT, CONVOLUTION, FILTER, and COMPANDING functions

  part 4: COMPANDING
  ______________________________________________________________________
*/
#if defined(__ADSP21161__) || defined(__2126x__) || defined(__2136x__)

                        _Pragma("linkage_name _a_compress_vec_noSPORT")
  int *a_compress(const int _input[], int _output[], int _length);

                        _Pragma("linkage_name _a_expand_vec_noSPORT")
  int *a_expand(const int _input[], int _output[], int _length);

                        _Pragma("linkage_name _mu_expand_vec_noSPORT")
  int *mu_expand(const int _input[], int _output[], int _length);

                        _Pragma("linkage_name _mu_compress_vec_noSPORT")
  int *mu_compress(const int _input[], int _output[], int _length);

#else

  /* Serial Port variants */

                        _Pragma("linkage_name _a_compress_vec")
  int *a_compress(const int _input[], int _output[], int _length);

                        _Pragma("linkage_name _a_expand_vec")
  int *a_expand(const int _input[], int _output[], int _length);

                        _Pragma("linkage_name _mu_expand_vec")
  int *mu_expand(const int _input[], int _output[], int _length);

                        _Pragma("linkage_name _mu_compress_vec")
  int *mu_compress(const int _input[], int _output[], int _length);

#endif

#endif /* 2116x or 2126x or 2136x */

#if defined(__cplusplus)
}
#endif

#endif /* guard */
