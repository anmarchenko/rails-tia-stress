# frozen_string_literal: true

module WorkloadPaths
  class Path5531
    INDEX = 5531
    MODEL_OFFSETS = [135, 99, 193, 94, 81, 126, 82, 127, 108, 173, 96, 130].freeze
    SALT = 11967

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
