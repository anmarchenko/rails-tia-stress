# frozen_string_literal: true

module WorkloadPaths
  class Path5870
    INDEX = 5870
    MODEL_OFFSETS = [116, 196, 131, 123, 47, 76, 104, 69, 63, 50].freeze
    SALT = 99089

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
