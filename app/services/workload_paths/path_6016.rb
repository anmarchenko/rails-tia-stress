# frozen_string_literal: true

module WorkloadPaths
  class Path6016
    INDEX = 6016
    MODEL_OFFSETS = [50, 69, 189, 78, 15, 32, 128, 100, 164].freeze
    SALT = 62057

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
