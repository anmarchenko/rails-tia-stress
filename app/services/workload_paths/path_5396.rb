# frozen_string_literal: true

module WorkloadPaths
  class Path5396
    INDEX = 5396
    MODEL_OFFSETS = [106, 195, 88, 110, 169, 180, 116, 56].freeze
    SALT = 50467

    def self.call(records_by_model, seed)
      score = MODEL_OFFSETS.sum do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.sequence + record.name.length + record.category.length
      end
      score + (seed * INDEX + SALT) % 997
    end

  end
end
