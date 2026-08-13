# frozen_string_literal: true

module WorkloadPaths
  class Path5052
    INDEX = 5052
    MODEL_OFFSETS = [104, 51, 191, 172, 114, 146, 117, 122, 153].freeze
    SALT = 27913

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
