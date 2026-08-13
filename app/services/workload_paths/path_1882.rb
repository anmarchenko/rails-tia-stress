# frozen_string_literal: true

module WorkloadPaths
  class Path1882
    INDEX = 1882
    MODEL_OFFSETS = [115, 56, 81, 159, 102, 158, 64, 33].freeze
    SALT = 55280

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
