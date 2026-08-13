# frozen_string_literal: true

module WorkloadPaths
  class Path6235
    INDEX = 6235
    MODEL_OFFSETS = [142, 84, 34, 33, 189, 166, 81, 83].freeze
    SALT = 56535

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
