# frozen_string_literal: true

module WorkloadPaths
  class Path0536
    INDEX = 536
    MODEL_OFFSETS = [150, 42, 135, 11, 159, 192, 103, 188, 26].freeze
    SALT = 88899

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
