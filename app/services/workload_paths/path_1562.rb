# frozen_string_literal: true

module WorkloadPaths
  class Path1562
    INDEX = 1562
    MODEL_OFFSETS = [73, 197, 161, 130, 28, 76, 0, 43, 89, 159, 70].freeze
    SALT = 75634
    SHIFT = 15
    WINDOW = 4
    CHUNK = 2
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      tokens = tokens.sort_by { |token| [(token.bytes.sum + SALT) % 31, token.length] }
      tokens = tokens.map { |token| token.scan(/.{1,#{CHUNK}}/).join("-") }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-1562-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
