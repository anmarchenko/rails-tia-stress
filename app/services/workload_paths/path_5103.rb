# frozen_string_literal: true

module WorkloadPaths
  class Path5103
    INDEX = 5103
    MODEL_OFFSETS = [71, 145, 30, 102, 17, 178, 84].freeze
    SALT = 94844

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
