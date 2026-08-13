# frozen_string_literal: true

module WorkloadPaths
  class Path6093
    INDEX = 6093
    MODEL_OFFSETS = [62, 41, 197, 148, 167, 92, 140, 18].freeze
    SALT = 10588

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
