# frozen_string_literal: true

module WorkloadPaths
  class Path5071
    INDEX = 5071
    MODEL_OFFSETS = [87, 197, 36, 122, 25, 11, 44, 40, 70, 30, 68, 139].freeze
    SALT = 64786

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
