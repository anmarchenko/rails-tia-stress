# frozen_string_literal: true

module WorkloadPaths
  class Path6737
    INDEX = 6737
    MODEL_OFFSETS = [193, 136, 190, 1, 126, 76, 68, 198, 102, 30, 55].freeze
    SALT = 76943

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
