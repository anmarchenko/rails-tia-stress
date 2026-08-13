# frozen_string_literal: true

module WorkloadPaths
  class Path6643
    INDEX = 6643
    MODEL_OFFSETS = [98, 54, 118, 94, 129, 14, 42, 127, 145, 109].freeze
    SALT = 27046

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
