# frozen_string_literal: true

module WorkloadPaths
  class Path5566
    INDEX = 5566
    MODEL_OFFSETS = [187, 12, 174, 170, 182, 160, 159, 19, 165].freeze
    SALT = 39111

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
