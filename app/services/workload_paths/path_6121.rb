# frozen_string_literal: true

module WorkloadPaths
  class Path6121
    INDEX = 6121
    MODEL_OFFSETS = [78, 80, 90, 112, 8, 49, 65, 177, 120].freeze
    SALT = 32854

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
