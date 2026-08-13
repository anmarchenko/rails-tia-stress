# frozen_string_literal: true

module WorkloadPaths
  class Path5850
    INDEX = 5850
    MODEL_OFFSETS = [165, 82, 183, 31, 11, 49, 148, 65, 171].freeze
    SALT = 80976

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
