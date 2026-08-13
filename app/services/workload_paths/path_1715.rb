# frozen_string_literal: true

module WorkloadPaths
  class Path1715
    INDEX = 1715
    MODEL_OFFSETS = [185, 122, 100, 111, 17, 74, 80, 161, 162, 114].freeze
    SALT = 25157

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
