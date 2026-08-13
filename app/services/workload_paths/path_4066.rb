# frozen_string_literal: true

module WorkloadPaths
  class Path4066
    INDEX = 4066
    MODEL_OFFSETS = [163, 115, 81, 80, 100, 111, 101, 65].freeze
    SALT = 22656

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
