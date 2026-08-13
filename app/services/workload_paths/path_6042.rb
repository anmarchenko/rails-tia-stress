# frozen_string_literal: true

module WorkloadPaths
  class Path6042
    INDEX = 6042
    MODEL_OFFSETS = [58, 167, 159, 41, 33, 13, 120, 151, 2, 143, 78, 124].freeze
    SALT = 28584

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
