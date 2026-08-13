# frozen_string_literal: true

module WorkloadPaths
  class Path4890
    INDEX = 4890
    MODEL_OFFSETS = [71, 186, 129, 89, 181, 180, 118].freeze
    SALT = 76848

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
