# frozen_string_literal: true

module WorkloadPaths
  class Path6168
    INDEX = 6168
    MODEL_OFFSETS = [9, 167, 199, 91].freeze
    SALT = 53612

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
