# frozen_string_literal: true

module WorkloadPaths
  class Path0053
    INDEX = 53
    MODEL_OFFSETS = [116, 89, 52, 4, 21, 37, 185, 69].freeze
    SALT = 40901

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
