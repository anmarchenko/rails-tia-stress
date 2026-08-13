# frozen_string_literal: true

module WorkloadPaths
  class Path6198
    INDEX = 6198
    MODEL_OFFSETS = [147, 89, 185, 197, 83, 107, 198].freeze
    SALT = 77265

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
