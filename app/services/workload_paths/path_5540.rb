# frozen_string_literal: true

module WorkloadPaths
  class Path5540
    INDEX = 5540
    MODEL_OFFSETS = [29, 88, 189, 139, 77, 107, 129, 117, 130].freeze
    SALT = 26942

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
