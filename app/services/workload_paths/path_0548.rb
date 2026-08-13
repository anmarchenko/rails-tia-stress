# frozen_string_literal: true

module WorkloadPaths
  class Path0548
    INDEX = 548
    MODEL_OFFSETS = [151, 162, 99, 73, 90, 147, 46].freeze
    SALT = 52814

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
