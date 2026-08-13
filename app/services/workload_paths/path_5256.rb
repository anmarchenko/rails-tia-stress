# frozen_string_literal: true

module WorkloadPaths
  class Path5256
    INDEX = 5256
    MODEL_OFFSETS = [161, 198, 97, 62, 136, 152, 36, 79, 55].freeze
    SALT = 63081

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
