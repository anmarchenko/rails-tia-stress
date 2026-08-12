# frozen_string_literal: true

module WorkloadPaths
  class Path4377
    INDEX = 4377
    MODEL_OFFSETS = [114, 78, 176, 82, 42, 23, 56].freeze
    SALT = 81438
    SHIFT = 21
    WINDOW = 5
    CHUNK = 2
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.map { |token| token.scan(/.{1,#{CHUNK}}/).join("-") }
      tokens = tokens.sort_by { |token| [(token.bytes.sum + SALT) % 31, token.length] }
      tokens = tokens.each_slice(WINDOW).map { |slice| slice.join("|") }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-4377-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
