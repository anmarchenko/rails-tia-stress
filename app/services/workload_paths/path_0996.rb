# frozen_string_literal: true

module WorkloadPaths
  class Path0996
    INDEX = 996
    MODEL_OFFSETS = [182, 132, 176, 83, 97, 107, 43, 121, 85, 195].freeze
    SALT = 52022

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
