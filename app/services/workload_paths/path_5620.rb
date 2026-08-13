# frozen_string_literal: true

module WorkloadPaths
  class Path5620
    INDEX = 5620
    MODEL_OFFSETS = [22, 172, 78, 125, 115, 108, 53, 19, 50].freeze
    SALT = 89775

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
