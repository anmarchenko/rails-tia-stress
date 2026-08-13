# frozen_string_literal: true

module WorkloadPaths
  class Path0875
    INDEX = 875
    MODEL_OFFSETS = [74, 3, 145, 180, 20, 96, 99, 26, 41, 83].freeze
    SALT = 25512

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
