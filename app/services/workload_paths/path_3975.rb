# frozen_string_literal: true

module WorkloadPaths
  class Path3975
    INDEX = 3975
    MODEL_OFFSETS = [121, 21, 156, 64, 25, 101, 174, 98, 117, 58].freeze
    SALT = 89725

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
