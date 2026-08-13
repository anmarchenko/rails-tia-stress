# frozen_string_literal: true

module WorkloadPaths
  class Path1614
    INDEX = 1614
    MODEL_OFFSETS = [56, 12, 13, 5, 44, 159].freeze
    SALT = 48585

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
