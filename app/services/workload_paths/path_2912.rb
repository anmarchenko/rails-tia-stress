# frozen_string_literal: true

module WorkloadPaths
  class Path2912
    INDEX = 2912
    MODEL_OFFSETS = [104, 156, 186, 65, 163, 9, 111, 5, 82, 61].freeze
    SALT = 79531
    SHIFT = 7
    WINDOW = 2
    CHUNK = 3
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.sort_by { |token| [(token.bytes.sum + SALT) % 31, token.length] }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      tokens = tokens.map { |token| token.scan(/.{1,#{CHUNK}}/).join("-") }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-2912-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
