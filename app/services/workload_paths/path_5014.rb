# frozen_string_literal: true

module WorkloadPaths
  class Path5014
    INDEX = 5014
    MODEL_OFFSETS = [83, 188, 78, 70, 94, 58, 21, 157, 179, 13, 43, 49].freeze
    SALT = 51227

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
