# frozen_string_literal: true

module WorkloadPaths
  class Path5910
    INDEX = 5910
    MODEL_OFFSETS = [118, 131, 109].freeze
    SALT = 71586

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
