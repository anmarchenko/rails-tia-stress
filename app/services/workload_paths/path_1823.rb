# frozen_string_literal: true

module WorkloadPaths
  class Path1823
    INDEX = 1823
    MODEL_OFFSETS = [22, 198, 115, 121, 163, 88, 43, 31, 182].freeze
    SALT = 18032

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
