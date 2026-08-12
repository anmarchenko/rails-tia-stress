# frozen_string_literal: true

module WorkloadPaths
  class Path2517
    INDEX = 2517
    MODEL_OFFSETS = [182, 188, 165, 156, 17, 116, 83, 78, 16, 120, 129, 158].freeze
    SALT = 10971
    SHIFT = 22
    WINDOW = 5
    CHUNK = 3
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.map.with_index { |token, index| "#{index ^ SALT}-#{token.reverse}" }
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      tokens = tokens.sort_by { |token| [(token.bytes.sum + SALT) % 31, token.length] }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-2517-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
