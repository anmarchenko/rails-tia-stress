# frozen_string_literal: true

module WorkloadPaths
  class Path6010
    INDEX = 6010
    MODEL_OFFSETS = [199, 69, 106, 34, 135, 32, 194, 53, 9, 147].freeze
    SALT = 42532
    SHIFT = 7
    WINDOW = 3
    CHUNK = 2
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.flat_map { |token| [token, token.bytes.sum.to_s(36)] }
      tokens = tokens.map { |token| token.scan(/.{1,#{CHUNK}}/).join("-") }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-6010-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
