# frozen_string_literal: true

module WorkloadPaths
  class Path3486
    INDEX = 3486
    MODEL_OFFSETS = [85, 169, 173, 198, 33, 12, 189, 71, 125, 188, 80, 117].freeze
    SALT = 41773
    SHIFT = 8
    WINDOW = 2
    CHUNK = 2
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      tokens = tokens.map { |token| token.scan(/.{1,#{CHUNK}}/).join("-") }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-3486-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
