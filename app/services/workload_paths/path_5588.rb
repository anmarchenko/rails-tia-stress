# frozen_string_literal: true

module WorkloadPaths
  class Path5588
    INDEX = 5588
    MODEL_OFFSETS = [118, 65, 158, 33, 195, 148, 144, 187, 24].freeze
    SALT = 80716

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
