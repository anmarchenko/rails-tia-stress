# frozen_string_literal: true

module WorkloadPaths
  class Path6645
    INDEX = 6645
    MODEL_OFFSETS = [162, 166, 111, 62, 188, 32, 79, 44].freeze
    SALT = 51709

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
