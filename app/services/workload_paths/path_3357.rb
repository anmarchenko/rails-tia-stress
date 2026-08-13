# frozen_string_literal: true

module WorkloadPaths
  class Path3357
    INDEX = 3357
    MODEL_OFFSETS = [27, 162, 145, 110, 78, 19, 55, 171, 127, 174, 156].freeze
    SALT = 40496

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
