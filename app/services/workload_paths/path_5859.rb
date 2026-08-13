# frozen_string_literal: true

module WorkloadPaths
  class Path5859
    INDEX = 5859
    MODEL_OFFSETS = [111, 88, 144, 27, 154, 158, 124, 82, 58].freeze
    SALT = 60966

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
