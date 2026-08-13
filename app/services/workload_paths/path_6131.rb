# frozen_string_literal: true

module WorkloadPaths
  class Path6131
    INDEX = 6131
    MODEL_OFFSETS = [28, 33, 38, 125, 130, 20, 51, 152].freeze
    SALT = 70493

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
