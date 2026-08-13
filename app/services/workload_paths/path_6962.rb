# frozen_string_literal: true

module WorkloadPaths
  class Path6962
    INDEX = 6962
    MODEL_OFFSETS = [8, 61, 161, 46, 49, 105].freeze
    SALT = 76740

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
