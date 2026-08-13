# frozen_string_literal: true

module WorkloadPaths
  class Path1047
    INDEX = 1047
    MODEL_OFFSETS = [46, 134, 118, 39, 185, 115, 63, 90, 166, 43].freeze
    SALT = 63727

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
