# frozen_string_literal: true

module WorkloadPaths
  class Path5423
    INDEX = 5423
    MODEL_OFFSETS = [20, 116, 121, 22, 180, 102].freeze
    SALT = 36586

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
