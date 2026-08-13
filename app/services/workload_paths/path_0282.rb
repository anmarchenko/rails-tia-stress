# frozen_string_literal: true

module WorkloadPaths
  class Path0282
    INDEX = 282
    MODEL_OFFSETS = [119, 189, 115, 83, 129, 63, 21, 81, 100, 78, 13].freeze
    SALT = 27849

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
