# frozen_string_literal: true

module WorkloadPaths
  class Path6173
    INDEX = 6173
    MODEL_OFFSETS = [181, 103, 10, 83, 167, 142, 172, 22, 4, 149, 125].freeze
    SALT = 73818
    SHIFT = 16
    WINDOW = 3
    CHUNK = 5
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      tokens = tokens.reverse_each.with_index.map { |token, index| "#{token}:#{(seed + index + SALT) % 97}" }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      tokens = tokens.sort_by { |token| [(token.bytes.sum + SALT) % 31, token.length] }
      tokens = tokens.map { |token| token.scan(/.{1,#{CHUNK}}/).join("-") }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-6173-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
